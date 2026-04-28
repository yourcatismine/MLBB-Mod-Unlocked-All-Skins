.class public Lcom/qiniu/droid/shortvideo/e/a;
.super Ljava/lang/Object;
.source "GLFrameBuffer.java"


# instance fields
.field private a:[I

.field private b:[I

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>(II)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/qiniu/droid/shortvideo/e/a;->c:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/e/a;->d:I

    const/4 v0, 0x1

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/e/a;->a:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->b:[I

    invoke-static {v1, v0, p1, p2}, Lcom/qiniu/droid/shortvideo/u/d;->a([I[III)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->b:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/e/a;->b:[I

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->a:[I

    if-eqz v0, :cond_1

    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/e/a;->a:[I

    :cond_1
    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->c:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->d:I

    return-void
.end method

.method public b()I
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->a:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->d:I

    return v0
.end method

.method public d()I
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->b:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public e()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/e/a;->c:I

    return v0
.end method
