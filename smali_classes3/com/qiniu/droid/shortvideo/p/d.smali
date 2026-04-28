.class public Lcom/qiniu/droid/shortvideo/p/d;
.super Lcom/qiniu/droid/shortvideo/p/g;
.source "Sticker.java"


# instance fields
.field protected A:F

.field protected B:F

.field protected C:I

.field protected D:I

.field private E:F

.field private F:I

.field private G:Landroid/graphics/Bitmap;

.field private H:Z

.field private I:Z

.field private J:Lcom/qiniu/droid/shortvideo/p/k;

.field private w:I

.field private x:I

.field protected y:F

.field protected z:F


# direct methods
.method public constructor <init>(II)V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->H:Z

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/d;->D:I

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->H:Z

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    return-void
.end method

.method private a(IZ)I
    .locals 5

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->n()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "Sticker is not setup."

    invoke-virtual {p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    return p1

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    const v0, 0x8006

    invoke-static {v0, v0}, Landroid/opengl/GLES20;->glBlendEquationSeparate(II)V

    const/16 v0, 0x303

    const/4 v1, 0x1

    invoke-static {v1, v0, v1, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/d;->w:I

    const v2, 0x8d40

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const v1, 0x8ce0

    const/16 v3, 0xde1

    const/4 v4, 0x0

    invoke-static {v2, v1, v3, p1, v4}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    if-eqz p2, :cond_1

    const/16 p2, 0x4000

    invoke-static {p2}, Landroid/opengl/GLES20;->glClear(I)V

    :cond_1
    iget p2, p0, Lcom/qiniu/droid/shortvideo/p/d;->x:I

    invoke-virtual {p0, p2}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    invoke-static {v2, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    return p1
.end method

.method private t()V
    .locals 13

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    int-to-float v3, v3

    mul-float v3, v3, v1

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    :cond_0
    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/d;->D:I

    int-to-float v3, v3

    mul-float v3, v3, v1

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    :cond_1
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->H:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    cmpl-float v3, v0, v1

    if-lez v3, :cond_2

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    sub-float/2addr v0, v3

    sub-float v0, v1, v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    iput v1, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    :cond_2
    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    cmpl-float v3, v0, v1

    if-lez v3, :cond_3

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    sub-float/2addr v0, v3

    sub-float v0, v1, v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    iput v1, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    :cond_3
    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    int-to-float v0, v0

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    int-to-float v3, v3

    div-float v7, v0, v3

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v4, v7, v3

    mul-float v0, v0, v4

    iget v5, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    mul-float v5, v5, v3

    iget v6, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    mul-float v6, v6, v4

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    mul-float v4, v4, v3

    sub-float/2addr v0, v7

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    sub-float/2addr v5, v1

    sub-float/2addr v6, v7

    iput v6, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    sub-float/2addr v4, v1

    const/high16 v1, -0x40800000    # -1.0f

    mul-float v5, v5, v1

    iput v5, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    mul-float v4, v4, v1

    iput v4, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    const/16 v1, 0x10

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    sub-float v0, v6, v0

    sub-float v12, v4, v5

    neg-float v6, v7

    const/4 v5, 0x0

    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    move-object v4, v1

    invoke-static/range {v4 .. v11}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    div-float/2addr v0, v3

    add-float/2addr v4, v0

    iget v5, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    div-float/2addr v12, v3

    add-float/2addr v5, v12

    const/4 v3, 0x0

    invoke-static {v1, v3, v4, v5, v2}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    iget-object v6, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v8, p0, Lcom/qiniu/droid/shortvideo/p/g;->e:F

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, -0x40800000    # -1.0f

    invoke-static/range {v6 .. v11}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    add-float/2addr v4, v0

    neg-float v0, v4

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    add-float/2addr v4, v12

    neg-float v4, v4

    invoke-static {v1, v3, v0, v4, v2}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    return-void
.end method

.method private u()V
    .locals 3

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/k;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    return-void
.end method


# virtual methods
.method public a(IIZ)I
    .locals 0

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/d;->x:I

    invoke-direct {p0, p1, p3}, Lcom/qiniu/droid/shortvideo/p/d;->a(IZ)I

    move-result p1

    const/4 p2, 0x0

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/d;->x:I

    return p1
.end method

.method public a(F)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/g;->e:F

    return-void
.end method

.method public a(Z)V
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    if-eqz p1, :cond_0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    :cond_0
    const/4 p1, 0x0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->D:I

    return-void
.end method

.method public b(I)I
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/qiniu/droid/shortvideo/p/d;->a(IZ)I

    move-result p1

    return p1
.end method

.method protected b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->b()V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->F:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/d;->E:F

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    return-void
.end method

.method public b(F)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->E:F

    return-void
.end method

.method public b(FF)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    return-void
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->H:Z

    return-void
.end method

.method public c(F)V
    .locals 6

    invoke-virtual {p0, p1}, Lcom/qiniu/droid/shortvideo/p/d;->a(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/g;->e:F

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, -0x40800000    # -1.0f

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    return-void
.end method

.method public c(FF)V
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    add-float/2addr p1, p2

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    return-void
.end method

.method public c(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/p/d;->I:Z

    return-void
.end method

.method protected i()[Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->I:Z

    const-string v1, "precision mediump float;\nuniform sampler2D u_tex;\nvarying vec2 v_tex_coord;\nuniform float u_alpha;\nvoid main() {\n    gl_FragColor = texture2D(u_tex, v_tex_coord) * u_alpha;\n}\n"

    if-eqz v0, :cond_0

    const-string v0, "attribute vec2 a_pos;\nattribute vec2 a_tex;\nvarying vec2 v_tex_coord;\nuniform mat4 u_mvp;\nuniform mat4 u_tex_trans;\nvoid main() {\n   gl_Position = u_mvp * vec4(a_pos, 0.0, 1.0);\n   gl_Position.y = -gl_Position.y;\n   v_tex_coord = (u_tex_trans * vec4(a_tex, 0.0, 1.0)).st;\n}\n"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "attribute vec2 a_pos;\nattribute vec2 a_tex;\nvarying vec2 v_tex_coord;\nuniform mat4 u_mvp;\nuniform mat4 u_tex_trans;\nvoid main() {\n   gl_Position = u_mvp * vec4(a_pos, 0.0, 1.0);\n   v_tex_coord = (u_tex_trans * vec4(a_tex, 0.0, 1.0)).st;\n}\n"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected j()[F
    .locals 1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/d;->e:[F

    return-object v0
.end method

.method protected l()[F
    .locals 5

    const/16 v0, 0x8

    new-array v0, v0, [F

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->B:F

    const/4 v3, 0x1

    aput v2, v0, v3

    const/4 v3, 0x2

    aput v1, v0, v3

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    const/4 v3, 0x3

    aput v1, v0, v3

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/d;->A:F

    const/4 v4, 0x4

    aput v3, v0, v4

    const/4 v4, 0x5

    aput v2, v0, v4

    const/4 v2, 0x6

    aput v3, v0, v2

    const/4 v2, 0x7

    aput v1, v0, v2

    return-object v0
.end method

.method public o()V
    .locals 4

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->w:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-array v3, v1, [I

    aput v0, v3, v2

    invoke-static {v1, v3, v2}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    iput v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->w:I

    :cond_0
    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->x:I

    if-eqz v0, :cond_1

    new-array v3, v1, [I

    aput v0, v3, v2

    invoke-static {v1, v3, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iput v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->x:I

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    :cond_2
    return-void
.end method

.method public p()Z
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->D:I

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "Sticker\'s bitmap is null, or it\'s width or height is 0, setup failed."

    invoke-virtual {v0, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    return v1

    :cond_1
    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/d;->a()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->w:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->D:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    mul-int v2, v2, v0

    mul-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v0}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_2
    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->D:I

    const/16 v3, 0x1908

    invoke-static {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/nio/ByteBuffer;III)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->x:I

    :cond_3
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/d;->t()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/d;->u()V

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->p()Z

    move-result v0

    return v0
.end method

.method protected r()Z
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->f:I

    const-string/jumbo v1, "u_alpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->F:I

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->r()Z

    move-result v0

    return v0
.end method

.method public s()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->C:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->G:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->D:I

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/d;->t()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/d;->J:Lcom/qiniu/droid/shortvideo/p/k;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/d;->u()V

    :cond_1
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->e()V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/p/g;->d()V

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/g;->q()Z

    return-void
.end method
