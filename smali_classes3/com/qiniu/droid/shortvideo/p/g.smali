.class public Lcom/qiniu/droid/shortvideo/p/g;
.super Ljava/lang/Object;
.source "TextureDrawer.java"


# instance fields
.field protected a:I

.field protected b:I

.field protected c:I

.field protected d:I

.field protected e:F

.field protected f:I

.field private g:I

.field private h:I

.field private i:I

.field protected j:[F

.field protected k:[F

.field private l:F

.field private m:F

.field private n:I

.field private o:I

.field private p:I

.field private q:I

.field private r:[F

.field private s:[F

.field private t:I

.field private u:I

.field private volatile v:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->l:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->m:F

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->c:[F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->r:[F

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->d:[F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->s:[F

    return-void
.end method

.method private a(FFFF)V
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v1, v1, v2

    iget v3, v0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    int-to-float v3, v3

    div-float v7, v1, v3

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v3, v7, v1

    mul-float v4, p1, v3

    mul-float v5, p3, v1

    mul-float v3, v3, p2

    mul-float v1, v1, p4

    sub-float v12, v4, v7

    sub-float/2addr v5, v2

    sub-float/2addr v3, v7

    sub-float/2addr v1, v2

    const/high16 v2, -0x40800000    # -1.0f

    mul-float v13, v5, v2

    mul-float v1, v1, v2

    const/16 v2, 0x10

    new-array v4, v2, [F

    iput-object v4, v0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    neg-float v6, v7

    const/4 v5, 0x0

    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static/range {v4 .. v11}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    iget-object v14, v0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v2, v0, Lcom/qiniu/droid/shortvideo/p/g;->e:F

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/high16 v19, -0x40800000    # -1.0f

    move/from16 v16, v2

    invoke-static/range {v14 .. v19}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    const/16 v2, 0x8

    new-array v2, v2, [F

    const/4 v4, 0x0

    aput v12, v2, v4

    const/4 v4, 0x1

    aput v1, v2, v4

    const/4 v4, 0x2

    aput v12, v2, v4

    const/4 v4, 0x3

    aput v13, v2, v4

    const/4 v4, 0x4

    aput v3, v2, v4

    const/4 v4, 0x5

    aput v1, v2, v4

    const/4 v1, 0x6

    aput v3, v2, v1

    const/4 v1, 0x7

    aput v13, v2, v1

    iput-object v2, v0, Lcom/qiniu/droid/shortvideo/p/g;->r:[F

    return-void
.end method

.method private b(II)V
    .locals 6

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->d:[F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->s:[F

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v2, v0, v1

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    int-to-float p1, p1

    mul-float p1, p1, v1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/4 p2, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x3f000000    # 0.5f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_0

    mul-float v3, v3, p1

    div-float/2addr v3, v0

    div-float/2addr v3, v4

    sub-float p1, v5, v3

    add-float/2addr v3, v5

    mul-float v0, v0, p1

    float-to-int v0, v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->t:I

    move p2, p1

    move v1, v3

    const/4 p1, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    div-float/2addr v0, p1

    div-float/2addr v0, v3

    div-float/2addr v0, v4

    sub-float p1, v5, v0

    add-float/2addr v0, v5

    mul-float v3, v3, p1

    float-to-int v2, v3

    iput v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->u:I

    :goto_0
    invoke-direct {p0, p2, v1, p1, v0}, Lcom/qiniu/droid/shortvideo/p/g;->a(FFFF)V

    return-void
.end method

.method private c(II)V
    .locals 17

    move-object/from16 v0, p0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/d;->c:[F

    iput-object v1, v0, Lcom/qiniu/droid/shortvideo/p/g;->r:[F

    iget v1, v0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v1, v1, v2

    iget v3, v0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    move/from16 v3, p1

    int-to-float v3, v3

    mul-float v4, v3, v2

    move/from16 v5, p2

    int-to-float v5, v5

    div-float/2addr v4, v5

    const/4 v6, 0x7

    const/4 v7, 0x6

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/16 v14, 0x8

    const/high16 v15, 0x40000000    # 2.0f

    const/16 v16, 0x0

    cmpg-float v4, v4, v1

    if-gez v4, :cond_0

    div-float/2addr v3, v1

    sub-float v1, v5, v3

    div-float/2addr v1, v15

    div-float/2addr v1, v5

    sub-float v3, v2, v1

    new-array v4, v14, [F

    aput v16, v4, v13

    aput v1, v4, v12

    aput v16, v4, v11

    aput v3, v4, v10

    aput v2, v4, v9

    aput v1, v4, v8

    aput v2, v4, v7

    aput v3, v4, v6

    iput-object v4, v0, Lcom/qiniu/droid/shortvideo/p/g;->s:[F

    goto :goto_0

    :cond_0
    mul-float v5, v5, v1

    sub-float v1, v3, v5

    div-float/2addr v1, v15

    div-float/2addr v1, v3

    sub-float v3, v2, v1

    new-array v4, v14, [F

    aput v1, v4, v13

    aput v16, v4, v12

    aput v1, v4, v11

    aput v2, v4, v10

    aput v3, v4, v9

    aput v16, v4, v8

    aput v3, v4, v7

    aput v2, v4, v6

    iput-object v4, v0, Lcom/qiniu/droid/shortvideo/p/g;->s:[F

    :goto_0
    return-void
.end method

.method private s()Z
    .locals 4

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->i()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-static {v2, v0}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private t()V
    .locals 8

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->h:I

    const v1, 0x8892

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->n:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->n:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->i:I

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->o:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/g;->o:I

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 0

    return-void
.end method

.method public a(F)V
    .locals 8

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    if-nez v0, :cond_0

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    :cond_0
    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->e:F

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, -0x40800000    # -1.0f

    move v4, p1

    invoke-static/range {v2 .. v7}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    return-void
.end method

.method public a(FF)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->l:F

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/g;->m:F

    return-void
.end method

.method public a(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/droid/shortvideo/p/g;->a(I[F)V

    return-void
.end method

.method public a(I[F)V
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/qiniu/droid/shortvideo/p/g;->a(I[FI)V

    return-void
.end method

.method public a(I[FI)V
    .locals 9

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->k()I

    move-result v0

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->g:I

    invoke-static {p1}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/g;->t()V

    :goto_0
    const/16 p1, 0x10

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p3, v0, :cond_1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->k:[F

    if-nez v2, :cond_1

    new-array v2, p1, [F

    iput-object v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->k:[F

    invoke-static {v2, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/p/g;->k:[F

    int-to-float v5, p3

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, -0x40800000    # -1.0f

    invoke-static/range {v3 .. v8}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    :cond_1
    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->l:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, v2, v3

    if-nez v4, :cond_2

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/g;->m:F

    cmpl-float v4, v4, v3

    if-eqz v4, :cond_5

    :cond_2
    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/p/g;->k:[F

    if-eqz v4, :cond_3

    iget v5, p0, Lcom/qiniu/droid/shortvideo/p/g;->m:F

    invoke-static {v4, v1, v2, v5, v3}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    :cond_3
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    if-eqz v2, :cond_4

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->l:F

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/g;->m:F

    invoke-static {v2, v1, p1, v4, v3}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    goto :goto_1

    :cond_4
    new-array p1, p1, [F

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    invoke-static {p1, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->l:F

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/g;->m:F

    invoke-static {p1, v1, v2, v4, v3}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    :goto_1
    iput v3, p0, Lcom/qiniu/droid/shortvideo/p/g;->l:F

    iput v3, p0, Lcom/qiniu/droid/shortvideo/p/g;->m:F

    :cond_5
    const/4 p1, 0x1

    if-ne p3, v0, :cond_7

    iget p3, p0, Lcom/qiniu/droid/shortvideo/p/g;->p:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->g:[F

    :goto_2
    invoke-static {p3, p1, v1, v0, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    goto :goto_3

    :cond_7
    iget p3, p0, Lcom/qiniu/droid/shortvideo/p/g;->p:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->k:[F

    invoke-static {p3, p1, v1, v0, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    :goto_3
    if-nez p2, :cond_8

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/d;->g:[F

    :cond_8
    iget p3, p0, Lcom/qiniu/droid/shortvideo/p/g;->q:I

    invoke-static {p3, p1, v1, p2, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->a:I

    iget p2, p0, Lcom/qiniu/droid/shortvideo/p/g;->b:I

    iget p3, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    invoke-static {p1, p2, p3, v0}, Landroid/opengl/GLES20;->glViewport(IIII)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->b()V

    const/4 p1, 0x5

    const/4 p2, 0x4

    invoke-static {p1, v1, p2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->a()V

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->d()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-static {v1}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    :cond_9
    const p1, 0x8892

    invoke-static {p1, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->k()I

    move-result p1

    invoke-static {p1, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    return-void
.end method

.method public a([F)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->s:[F

    return-void
.end method

.method public a(II)Z
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    const/4 p1, 0x1

    return p1
.end method

.method public a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne p3, v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/g;->c(II)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne p3, v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/g;->b(II)V

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->p()Z

    move-result p1

    return p1
.end method

.method protected b()V
    .locals 0

    return-void
.end method

.method protected c()V
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    if-eqz v0, :cond_0

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    :cond_0
    return-void
.end method

.method protected d()V
    .locals 4

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->g:I

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    aput v0, v2, v3

    invoke-static {v1, v2, v3}, Landroid/opengl/GLES30;->glDeleteVertexArrays(I[II)V

    iput v3, p0, Lcom/qiniu/droid/shortvideo/p/g;->g:I

    :cond_0
    return-void
.end method

.method protected e()V
    .locals 4

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->h:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-array v3, v1, [I

    aput v0, v3, v2

    invoke-static {v1, v3, v2}, Landroid/opengl/GLES20;->glDeleteBuffers(I[II)V

    iput v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->h:I

    :cond_0
    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->i:I

    if-eqz v0, :cond_1

    new-array v3, v1, [I

    aput v0, v3, v2

    invoke-static {v1, v3, v2}, Landroid/opengl/GLES20;->glDeleteBuffers(I[II)V

    iput v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->i:I

    :cond_1
    return-void
.end method

.method public f()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->t:I

    return v0
.end method

.method public g()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->u:I

    return v0
.end method

.method public h()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    return v0
.end method

.method protected i()[Ljava/lang/String;
    .locals 2

    const-string v0, "attribute vec2 a_pos;\nattribute vec2 a_tex;\nvarying vec2 v_tex_coord;\nuniform mat4 u_mvp;\nuniform mat4 u_tex_trans;\nvoid main() {\n   gl_Position = u_mvp * vec4(a_pos, 0.0, 1.0);\n   v_tex_coord = (u_tex_trans * vec4(a_tex, 0.0, 1.0)).st;\n}\n"

    const-string v1, "precision mediump float;\nuniform sampler2D u_tex;\nvarying vec2 v_tex_coord;\nvoid main() {\n  gl_FragColor = texture2D(u_tex, v_tex_coord);\n}\n"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected j()[F
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->s:[F

    return-object v0
.end method

.method protected k()I
    .locals 1

    const/16 v0, 0xde1

    return v0
.end method

.method protected l()[F
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->r:[F

    return-object v0
.end method

.method public m()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    return v0
.end method

.method public n()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->v:Z

    return v0
.end method

.method public o()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->v:Z

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->c()V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->e()V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->d()V

    return-void
.end method

.method public p()Z
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/g;->s()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->r()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->q()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->v:Z

    return v0
.end method

.method protected q()Z
    .locals 6

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->l()[F

    move-result-object v0

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->j()[F

    move-result-object v0

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    invoke-virtual {v2}, Ljava/nio/FloatBuffer;->rewind()Ljava/nio/Buffer;

    const/4 v0, 0x2

    new-array v3, v0, [I

    const/4 v4, 0x0

    invoke-static {v0, v3, v4}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    aget v0, v3, v4

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->h:I

    const/4 v5, 0x1

    aget v3, v3, v5

    iput v3, p0, Lcom/qiniu/droid/shortvideo/p/g;->i:I

    const v3, 0x8892

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const/16 v0, 0x20

    const v5, 0x88e4

    invoke-static {v3, v0, v1, v5}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/g;->i:I

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    invoke-static {v3, v0, v2, v5}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->c()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->g:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/g;->t()V

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v4}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    :cond_1
    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const-string v0, "TextureDrawer setup VAO, VBOs."

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected r()Z
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string v1, "a_pos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->n:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string v1, "a_tex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->o:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string/jumbo v1, "u_mvp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->p:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string/jumbo v1, "u_tex_trans"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->q:I

    const-string v0, "TextureDrawer glBindAttribLocation"

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
