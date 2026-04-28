.class public Lcom/qiniu/droid/shortvideo/f/c;
.super Lcom/qiniu/droid/shortvideo/f/a;
.source "GLTransformMatrix.java"


# instance fields
.field f:F

.field g:F

.field h:F

.field i:F

.field j:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/f/a;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/f/c;->f:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/qiniu/droid/shortvideo/f/c;->g:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/f/c;->h:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/f/c;->i:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/f/c;->j:Z

    return-void
.end method


# virtual methods
.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/f/c;->j:Z

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/f/c;->b()V

    return-void
.end method

.method protected b()V
    .locals 11

    invoke-static {}, Lcom/qiniu/droid/shortvideo/f/a;->c()[F

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/f/c;->j:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    iget v1, p0, Lcom/qiniu/droid/shortvideo/f/c;->h:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    iget v3, p0, Lcom/qiniu/droid/shortvideo/f/c;->i:F

    neg-float v3, v3

    mul-float v3, v3, v2

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v4, v1, v3, v2}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    iget v7, p0, Lcom/qiniu/droid/shortvideo/f/c;->f:F

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static/range {v5 .. v10}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    iget v1, p0, Lcom/qiniu/droid/shortvideo/f/c;->g:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v4, v1, v1, v2}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    return-void
.end method
