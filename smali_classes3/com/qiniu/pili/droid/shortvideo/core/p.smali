.class public Lcom/qiniu/pili/droid/shortvideo/core/p;
.super Lcom/qiniu/pili/droid/shortvideo/core/j;
.source "ShortVideoRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;
.implements Lcom/qiniu/droid/shortvideo/a/b$b;
.implements Lcom/qiniu/pili/droid/shortvideo/core/i$b;


# instance fields
.field private A0:I

.field private B0:I

.field private volatile C0:Z

.field private volatile D0:Z

.field private E0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private volatile Y:Z

.field private volatile Z:Z

.field private volatile a0:Z

.field private volatile b0:Z

.field private c0:Lcom/qiniu/droid/shortvideo/a/b;

.field private d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

.field private e0:Lcom/qiniu/droid/shortvideo/o/c;

.field private f0:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

.field private g0:Lcom/qiniu/droid/shortvideo/p/k;

.field private h0:Lcom/qiniu/droid/shortvideo/o/b;

.field private i0:Lcom/qiniu/droid/shortvideo/a/d;

.field private j0:Lcom/qiniu/droid/shortvideo/s/d;

.field private k0:Lcom/qiniu/droid/shortvideo/p/i;

.field private l0:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

.field private m0:Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;

.field private n0:Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;

.field private o0:Ljava/lang/Object;

.field private p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private q0:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

.field private r0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

.field private s0:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

.field private volatile t0:Z

.field private volatile u0:Z

.field private v0:I

.field private w0:F

.field private x0:F

.field private final y0:Ljava/lang/Object;

.field private z0:J


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->u0:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->w0:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->x0:F

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->y0:Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->A0:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->B0:I

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/p$a;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/p$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/p;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->E0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoRecorderCore"

    const-string v2, "init"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private A()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->C0:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->D0:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->C0:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->D0:Z

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/droid/shortvideo/o/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->e0:Lcom/qiniu/droid/shortvideo/o/c;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/p;Lcom/qiniu/droid/shortvideo/o/c;)Lcom/qiniu/droid/shortvideo/o/c;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->e0:Lcom/qiniu/droid/shortvideo/o/c;

    return-object p1
.end method

.method private a(IIIJ)V
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/l;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/l;-><init>()V

    invoke-virtual {v0, p2, p3}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;

    invoke-direct {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;-><init>()V

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->setWidth(I)V

    invoke-virtual {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->setHeight(I)V

    invoke-virtual {p1, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->setTimestampMs(J)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/l;->s()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->setData([B)V

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->setDataFormat(Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame$a;)V

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->n0:Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;

    if-eqz p2, :cond_0

    invoke-interface {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;->onFrameCaptured(Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;)V

    :cond_0
    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->t0:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->u0:Z

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/p;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->a0:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/p;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->y0:Ljava/lang/Object;

    return-object p0
.end method

.method private b(IIIJ)V
    .locals 8

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->A()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->k0:Lcom/qiniu/droid/shortvideo/p/i;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/i;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/i;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->k0:Lcom/qiniu/droid/shortvideo/p/i;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->k0:Lcom/qiniu/droid/shortvideo/p/i;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->k0:Lcom/qiniu/droid/shortvideo/p/i;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->isHWCodecEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v0, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(J)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->f()J

    move-result-wide v0

    sub-long v6, p4, v0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->e0:Lcom/qiniu/droid/shortvideo/o/c;

    move v1, p1

    move v2, p2

    move v3, p3

    move-wide v4, v6

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/droid/shortvideo/o/c;->a(IIIJ)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "input frame texId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " width: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " height: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " timestampNs:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HWVideoEncoder"

    invoke-virtual {v0, p2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->g0:Lcom/qiniu/droid/shortvideo/p/k;

    if-nez v0, :cond_3

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/k;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->g0:Lcom/qiniu/droid/shortvideo/p/k;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->g0:Lcom/qiniu/droid/shortvideo/p/k;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object v1

    invoke-virtual {v0, p2, p3, v1}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    :cond_3
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->g0:Lcom/qiniu/droid/shortvideo/p/k;

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->f0:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    if-nez p2, :cond_4

    new-instance p2, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result p3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v0

    invoke-direct {p2, p3, v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;-><init>(II)V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->f0:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    :cond_4
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->f0:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p3

    invoke-virtual {p2, p1, p3, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Ljava/nio/ByteBuffer;IJ)Z

    :cond_5
    :goto_0
    iput-wide p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->z0:J

    return-void
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/p;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->b0:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/p;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->o0:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/p;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object p0
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/p;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->v0:I

    return p0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/p;)F
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->w0:F

    return p0
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/core/p;)F
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->x0:F

    return p0
.end method


# virtual methods
.method public a(F)V
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->m:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setZoom: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/a/b;->a(F)V

    return-void
.end method

.method public a(FF)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_2

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/o/b;->a(FF)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->y0:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->e0:Lcom/qiniu/droid/shortvideo/o/c;

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1, p2}, Lcom/qiniu/droid/shortvideo/o/c;->a(FF)V

    goto :goto_0

    :cond_1
    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->w0:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->x0:F

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoRecorderCore"

    const-string/jumbo v0, "setTextureScale failed, params must be greater than 0!"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(IIII)V
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->a:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->Z:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->Y:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->Z:Z

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->d()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/droid/shortvideo/o/b;->a(IIII)V

    return-void
.end method

.method public a(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 1

    invoke-virtual {p1}, Landroid/opengl/GLSurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iput-object p6, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->q0:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->r0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    invoke-super {p0, v0, p3, p5, p7}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    new-instance p3, Lcom/qiniu/droid/shortvideo/a/b;

    invoke-direct {p3, v0, p2}, Lcom/qiniu/droid/shortvideo/a/b;-><init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;)V

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    new-instance p2, Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {p7}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getDisplayMode()Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-result-object p3

    invoke-direct {p2, p1, p6, p3}, Lcom/qiniu/droid/shortvideo/o/b;-><init>(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    new-instance p1, Lcom/qiniu/droid/shortvideo/a/d;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/a/d;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->i0:Lcom/qiniu/droid/shortvideo/a/d;

    new-instance p1, Lcom/qiniu/droid/shortvideo/s/d;

    invoke-direct {p1, v0}, Lcom/qiniu/droid/shortvideo/s/d;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {p4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->isHWCodecEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-direct {p1, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-direct {p1, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->E0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/a/b;->a(Lcom/qiniu/droid/shortvideo/a/b$b;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->m0:Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/a/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/o/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->i0:Lcom/qiniu/droid/shortvideo/a/d;

    invoke-virtual {p4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/a/d;->a(I)V

    return-void
.end method

.method public final a(Lcom/qiniu/pili/droid/shortvideo/PLCameraParamSelectListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/a/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLCameraParamSelectListener;)V

    return-void
.end method

.method public final a(Lcom/qiniu/pili/droid/shortvideo/PLCameraPreviewListener;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/a/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLCameraPreviewListener;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "switching camera +"

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->q()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/a/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->r()V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "switching camera -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->u:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoRecorderCore"

    const-string v2, "captureFrame"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->n0:Lcom/qiniu/pili/droid/shortvideo/PLCaptureFrameListener;

    iput-boolean p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->u0:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->t0:Z

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->s0:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->C:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/o/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;)V
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->l:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->m0:Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/a/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;)V

    :cond_1
    return-void
.end method

.method public final a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->E:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v0, p2}, Lcom/qiniu/droid/shortvideo/o/b;->a(Z)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->l0:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->B:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setWatermark +"

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "setWatermark -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Z)V
    .locals 0

    invoke-super {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/a/b;->a()V

    return-void
.end method

.method public a(Landroid/opengl/GLSurfaceView;Lcom/qiniu/droid/shortvideo/u/b;)Z
    .locals 9

    if-nez p2, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoRecorderCore"

    const-string v0, "Error on recoverFromDraft, null draft"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->b()Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->r0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->d()Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->h()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->a()Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->c()Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->q0:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->e()Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    move-result-object v8

    iput-object v8, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->r0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget-object v7, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->q0:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->k()Lcom/qiniu/pili/droid/shortvideo/core/i;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(J)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {p1, p0}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Lcom/qiniu/pili/droid/shortvideo/core/i$b;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Lcom/qiniu/droid/shortvideo/u/b;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized a(Ljava/lang/String;)Z
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->b:Lcom/qiniu/pili/droid/shortvideo/core/b;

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
    invoke-super {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(D)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public b(I)V
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->k:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setExposureCompensation: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/a/b;->a(I)V

    return-void
.end method

.method public b(IIII)V
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->l:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoRecorderCore"

    const-string v2, "manualFocus"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/droid/shortvideo/a/b;->a(IIII)V

    :cond_1
    return-void
.end method

.method public b(Ljava/lang/String;Z)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->F:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setFilter: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public b(Ljava/lang/String;)Z
    .locals 8

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->f0:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->r0:Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->q0:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    iget-object v7, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)Z

    move-result p1

    return p1
.end method

.method public c()Lorg/json/JSONObject;
    .locals 10

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->C0:Z

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->D:Z

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const/4 v6, 0x0

    const/4 v7, 0x1

    cmpl-double v8, v2, v4

    if-nez v8, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->q0:Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    const/4 v3, 0x1

    :goto_1
    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/s/d;->f()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    const/4 v4, 0x1

    :goto_2
    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v5}, Lcom/qiniu/droid/shortvideo/s/d;->g()Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object v5

    if-nez v5, :cond_3

    const/4 v5, 0x0

    goto :goto_3

    :cond_3
    const/4 v5, 0x1

    :goto_3
    iget-object v8, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    if-nez v8, :cond_4

    iget-object v8, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    if-nez v8, :cond_4

    goto :goto_4

    :cond_4
    const/4 v6, 0x1

    :goto_4
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v9, "operation_record_camera_capture"

    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v9, "operation_record_microphone_capture"

    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v9, "operation_record_section"

    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "operation_record_mirror"

    invoke-virtual {v8, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_mute"

    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_speed"

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_beauty"

    invoke-virtual {v8, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_filter"

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_watermark"

    invoke-virtual {v8, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_audio_mix"

    invoke-virtual {v8, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "data_type"

    :try_start_1
    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v8

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public c(I)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/o/b;->a(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->y0:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->e0:Lcom/qiniu/droid/shortvideo/o/c;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lcom/qiniu/droid/shortvideo/o/c;->a(I)V

    goto :goto_0

    :cond_0
    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->v0:I

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public c(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->n:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setMirrorForEncode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->D0:Z

    return-void
.end method

.method public d(Z)V
    .locals 4

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->n:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->C0:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    const-string v1, "ShortVideoRecorderCore"

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/o/b;->b(Z)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setMirrorForPreview : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "setMirrorForPreview failed : you must prepare first"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public declared-synchronized h()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->a0:Z

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->d0:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->z0:J

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->A0:I

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->B0:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected k()Lcom/qiniu/pili/droid/shortvideo/core/i;
    .locals 5

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/core/i;-><init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    return-object v0
.end method

.method protected l()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->a0:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->d:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected m()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->b0:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected n()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->b0:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected o()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->Z:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->b:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onDrawFrame(IIIJ[F)I
    .locals 17

    move-object/from16 v7, p0

    move/from16 v0, p2

    move/from16 v15, p3

    iget-boolean v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->t0:Z

    if-eqz v1, :cond_0

    iget-boolean v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->u0:Z

    if-nez v1, :cond_0

    invoke-direct/range {p0 .. p5}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(IIIJ)V

    :cond_0
    iget-object v8, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->s0:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v8, :cond_1

    move/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    move-wide/from16 v12, p4

    move-object/from16 v14, p6

    invoke-interface/range {v8 .. v14}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result v1

    goto :goto_0

    :cond_1
    move/from16 v1, p1

    :goto_0
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/d;->b:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v8, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->l0:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v8, :cond_2

    move v9, v1

    move/from16 v10, p2

    move/from16 v11, p3

    move-wide/from16 v12, p4

    move-object/from16 v14, p6

    invoke-interface/range {v8 .. v14}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result v3

    if-lez v3, :cond_2

    move v1, v3

    :cond_2
    iget-object v3, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/s/d;->i()Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v3, v0, v15}, Lcom/qiniu/droid/shortvideo/s/d;->a(II)V

    :cond_3
    iget-object v3, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v3, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(I)I

    move-result v8

    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-boolean v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->t0:Z

    if-eqz v1, :cond_4

    iget-boolean v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->u0:Z

    if-eqz v1, :cond_4

    move-object/from16 v1, p0

    move v2, v8

    move/from16 v3, p2

    move/from16 v4, p3

    move-wide/from16 v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(IIIJ)V

    :cond_4
    iget-boolean v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->a0:Z

    if-eqz v1, :cond_9

    iget-boolean v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/j;->d:Z

    if-eqz v1, :cond_9

    iget-object v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->i0:Lcom/qiniu/droid/shortvideo/a/d;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/a/d;->a()Z

    move-result v1

    if-nez v1, :cond_9

    move-wide/from16 v1, p4

    long-to-double v1, v1

    iget-wide v3, v7, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    double-to-long v9, v1

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "video frame captured texId:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " width:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " height:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ts:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ShortVideoRecorderCore"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->IsConstFrameRateEnabled()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->p0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v1

    iget-wide v2, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->z0:J

    sub-long v2, v9, v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    iget-wide v11, v7, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    const/high16 v6, 0x447a0000    # 1000.0f

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    cmpl-double v16, v11, v13

    if-lez v16, :cond_5

    long-to-float v4, v2

    int-to-float v1, v1

    const v5, 0x3fa66666    # 1.3f

    mul-float v1, v1, v5

    div-float/2addr v6, v1

    cmpg-float v1, v4, v6

    if-gez v1, :cond_7

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Abandoned frame for timestamp:"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", LastTimeStamp: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->z0:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "; delta"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "; count:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->A0:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->A0:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->A0:I

    return v8

    :cond_5
    cmpg-double v16, v11, v13

    if-gez v16, :cond_7

    iget v11, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->B0:I

    if-eqz v11, :cond_7

    sget-object v11, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Init Delta value:"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "ShortVideoRecorderCore"

    invoke-virtual {v11, v13, v12}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    long-to-float v11, v2

    int-to-float v12, v1

    const v13, 0x3f333333    # 0.7f

    mul-float v12, v12, v13

    div-float v12, v6, v12

    cmpl-float v11, v11, v12

    if-lez v11, :cond_6

    const-wide/16 v11, 0x2

    div-long/2addr v2, v11

    goto :goto_1

    :cond_6
    iget-wide v11, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->z0:J

    mul-long v13, v2, v4

    add-long/2addr v11, v13

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Final Delta value:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "; Target timestamp:"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "; End:"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ShortVideoRecorderCore"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    cmp-long v1, v11, v9

    if-gez v1, :cond_7

    add-long/2addr v11, v13

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Inserted frame timestamp: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ShortVideoRecorderCore"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v1, p0

    move v2, v8

    move/from16 v3, p2

    move/from16 v4, p3

    move-wide v5, v11

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(IIIJ)V

    goto :goto_2

    :cond_7
    iget v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->B0:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v7, Lcom/qiniu/pili/droid/shortvideo/core/p;->B0:I

    :cond_8
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "video frame captured texId:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " width:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " height:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ts:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ShortVideoRecorderCore"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v1, p0

    move v2, v8

    move/from16 v3, p2

    move/from16 v4, p3

    move-wide v5, v9

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/pili/droid/shortvideo/core/p;->b(IIIJ)V

    :cond_9
    return v8

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public onSurfaceChanged(II)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/a/b;->a(II)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->s0:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->l0:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_1
    return-void
.end method

.method public onSurfaceCreated()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/o/b;->a()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/a/b;->a(Landroid/graphics/SurfaceTexture;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/qiniu/droid/shortvideo/n/d;->c()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->o0:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_1

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->s0:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->l0:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->Y:Z

    return-void
.end method

.method public onSurfaceDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->a()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->s0:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->l0:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->Y:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->f0:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->f0:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->g0:Lcom/qiniu/droid/shortvideo/p/k;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->g0:Lcom/qiniu/droid/shortvideo/p/k;

    :cond_3
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->k0:Lcom/qiniu/droid/shortvideo/p/i;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->k0:Lcom/qiniu/droid/shortvideo/p/i;

    :cond_4
    return-void
.end method

.method public q()V
    .locals 1

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->q()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->Z:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->b0:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->e0:Lcom/qiniu/droid/shortvideo/o/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/o/c;->a()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/o/b;->b()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/b;->f()V

    return-void
.end method

.method public r()V
    .locals 1

    invoke-super {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->r()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->h0:Lcom/qiniu/droid/shortvideo/o/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/o/b;->c()V

    return-void
.end method

.method public s()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->j0:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->b()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;

    move-result-object v0

    return-object v0
.end method

.method public t()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/b;->b()I

    move-result v0

    return v0
.end method

.method public u()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/b;->c()I

    move-result v0

    return v0
.end method

.method public v()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/b;->d()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public w()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/b;->e()Z

    move-result v0

    return v0
.end method

.method public x()V
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->i:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/p;->a(Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting$CAMERA_FACING_ID;)V

    return-void
.end method

.method public y()Z
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->j:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoRecorderCore"

    const-string/jumbo v2, "turnLightOff"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/b;->g()Z

    move-result v0

    return v0
.end method

.method public z()Z
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->j:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoRecorderCore"

    const-string/jumbo v2, "turnLightOn"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/p;->c0:Lcom/qiniu/droid/shortvideo/a/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/b;->h()Z

    move-result v0

    return v0
.end method
