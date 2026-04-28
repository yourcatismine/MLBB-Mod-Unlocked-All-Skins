.class public abstract Lcom/qiniu/droid/shortvideo/i/e;
.super Lcom/qiniu/droid/shortvideo/g/a;
.source "GLTransition.java"


# instance fields
.field protected i:I

.field protected j:F

.field protected k:Z

.field private l:I

.field private m:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/g/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/i/e;->k:Z

    return-void
.end method


# virtual methods
.method public a(F)V
    .locals 2

    iput p1, p0, Lcom/qiniu/droid/shortvideo/i/e;->j:F

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->j:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->j:F

    :cond_1
    :goto_0
    return-void
.end method

.method protected a(I)V
    .locals 1

    invoke-super {p0, p1}, Lcom/qiniu/droid/shortvideo/g/a;->a(I)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/i/e;->i:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->j:F

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget-boolean p1, p0, Lcom/qiniu/droid/shortvideo/i/e;->k:Z

    if-nez p1, :cond_0

    const p1, 0x84c1

    invoke-static {p1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/i/e;->m:I

    const/16 v0, 0xde1

    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/i/e;->l:I

    const/4 v0, 0x1

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    :cond_0
    return-void
.end method

.method public b()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/g/a;->b()V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->k:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string/jumbo v1, "targetTexture"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->l:I

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/g/a;->c:Lcom/qiniu/droid/shortvideo/e/b;

    const-string v1, "progress"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/e/b;->b(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->i:I

    return-void
.end method

.method public b(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/i/e;->m:I

    return-void
.end method

.method protected d()V
    .locals 2

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/g/a;->d()V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/i/e;->k:Z

    if-nez v0, :cond_0

    const v0, 0x84c1

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v0, 0xde1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    :cond_0
    return-void
.end method
