.class public Lcom/qiniu/droid/shortvideo/f/b;
.super Lcom/qiniu/droid/shortvideo/f/a;
.source "GLScaleTypeMatrix.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/f/b$a;
    }
.end annotation


# instance fields
.field private f:Lcom/qiniu/droid/shortvideo/f/b$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/f/a;-><init>()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/f/b$a;->b:Lcom/qiniu/droid/shortvideo/f/b$a;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/f/b;->f:Lcom/qiniu/droid/shortvideo/f/b$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/qiniu/droid/shortvideo/f/b$a;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/f/b;->f:Lcom/qiniu/droid/shortvideo/f/b$a;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/f/b;->f:Lcom/qiniu/droid/shortvideo/f/b$a;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/f/b;->b()V

    return-void
.end method

.method protected b()V
    .locals 21

    move-object/from16 v0, p0

    iget v1, v0, Lcom/qiniu/droid/shortvideo/f/a;->a:F

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-eqz v3, :cond_4

    iget v3, v0, Lcom/qiniu/droid/shortvideo/f/a;->b:F

    cmpl-float v4, v3, v2

    if-eqz v4, :cond_4

    iget v4, v0, Lcom/qiniu/droid/shortvideo/f/a;->c:F

    cmpl-float v5, v4, v2

    if-eqz v5, :cond_4

    iget v5, v0, Lcom/qiniu/droid/shortvideo/f/a;->d:F

    cmpl-float v2, v5, v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v4, v4, v2

    div-float/2addr v4, v5

    mul-float v1, v1, v2

    div-float/2addr v1, v3

    iget-object v2, v0, Lcom/qiniu/droid/shortvideo/f/b;->f:Lcom/qiniu/droid/shortvideo/f/b$a;

    sget-object v3, Lcom/qiniu/droid/shortvideo/f/b$a;->b:Lcom/qiniu/droid/shortvideo/f/b$a;

    if-ne v2, v3, :cond_2

    cmpg-float v2, v1, v4

    if-gez v2, :cond_1

    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    neg-float v2, v4

    div-float v7, v2, v1

    div-float v8, v4, v1

    const/4 v6, 0x0

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static/range {v5 .. v12}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    goto :goto_0

    :cond_1
    iget-object v13, v0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    neg-float v2, v1

    div-float v17, v2, v4

    div-float v18, v1, v4

    const/4 v14, 0x0

    const/high16 v15, -0x40800000    # -1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v19, -0x40800000    # -1.0f

    const/high16 v20, 0x3f800000    # 1.0f

    invoke-static/range {v13 .. v20}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    goto :goto_0

    :cond_2
    cmpg-float v2, v1, v4

    if-gez v2, :cond_3

    iget-object v5, v0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    neg-float v2, v1

    div-float v9, v2, v4

    div-float v10, v1, v4

    const/4 v6, 0x0

    const/high16 v7, -0x40800000    # -1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static/range {v5 .. v12}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    goto :goto_0

    :cond_3
    iget-object v13, v0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    neg-float v2, v4

    div-float v15, v2, v1

    div-float v16, v4, v1

    const/4 v14, 0x0

    const/high16 v17, -0x40800000    # -1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    const/high16 v19, -0x40800000    # -1.0f

    const/high16 v20, 0x3f800000    # 1.0f

    invoke-static/range {v13 .. v20}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    :cond_4
    :goto_0
    return-void
.end method
