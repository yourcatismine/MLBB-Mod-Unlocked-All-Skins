.class public Lcom/qiniu/droid/shortvideo/p/l;
.super Lcom/qiniu/droid/shortvideo/p/k;
.source "TextureReader.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    return-void
.end method


# virtual methods
.method protected j()[F
    .locals 1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->e:[F

    return-object v0
.end method

.method public s()[B
    .locals 12

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->w:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    const v2, 0x8ce0

    const/16 v3, 0xde1

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v0, v4}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    mul-int/lit8 v0, v0, 0x4

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    mul-int v0, v0, v2

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget v7, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    iget v8, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v9, 0x1908

    const/16 v10, 0x1401

    move-object v11, v0

    invoke-static/range {v5 .. v11}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    invoke-static {v1, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method
