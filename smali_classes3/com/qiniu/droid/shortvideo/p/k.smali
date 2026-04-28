.class public Lcom/qiniu/droid/shortvideo/p/k;
.super Lcom/qiniu/droid/shortvideo/p/g;
.source "TextureProcessor.java"


# instance fields
.field protected w:I

.field protected x:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    return-void
.end method

.method private b(II)Z
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x1908

    invoke-static {v0, p1, p2, v1}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/nio/ByteBuffer;III)I

    move-result p1

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    const/4 p1, 0x1

    return p1
.end method

.method private s()V
    .locals 4

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    aput v0, v2, v3

    invoke-static {v1, v2, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iput v3, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    :cond_0
    return-void
.end method

.method private t()V
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->a()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->w:I

    return-void
.end method


# virtual methods
.method public a(I[FII)I
    .locals 4

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->w:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const v0, 0x8ce0

    const/16 v2, 0xde1

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, p3, v3}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    const/16 v0, 0x4000

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    invoke-virtual {p0, p1, p2, p4}, Lcom/qiniu/droid/shortvideo/p/g;->a(I[FI)V

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return p3
.end method

.method public a(II)Z
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;->s()V

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->b(II)Z

    move-result p1

    return p1
.end method

.method public b(I)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[F)I

    move-result p1

    return p1
.end method

.method public b(I[F)I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    invoke-virtual {p0, p1, p2, v0}, Lcom/qiniu/droid/shortvideo/p/k;->b(I[FI)I

    move-result p1

    return p1
.end method

.method public b(I[FI)I
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/qiniu/droid/shortvideo/p/k;->a(I[FII)I

    move-result p1

    return p1
.end method

.method public c(I[FI)I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/qiniu/droid/shortvideo/p/k;->a(I[FII)I

    move-result p1

    return p1
.end method

.method public o()V
    .locals 4

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->w:I

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    aput v0, v2, v3

    invoke-static {v1, v2, v3}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    iput v3, p0, Lcom/qiniu/droid/shortvideo/p/k;->w:I

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;->s()V

    return-void
.end method

.method public p()Z
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;->t()V

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->p()Z

    move-result v0

    return v0
.end method
