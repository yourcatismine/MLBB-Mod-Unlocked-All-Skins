.class public abstract Lcom/qiniu/droid/shortvideo/f/a;
.super Ljava/lang/Object;
.source "GLMatrix.java"


# instance fields
.field protected a:F

.field protected b:F

.field protected c:F

.field protected d:F

.field protected e:[F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/qiniu/droid/shortvideo/f/a;->c()[F

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    return-void
.end method

.method public static c()[F
    .locals 2

    const/16 v0, 0x10

    new-array v0, v0, [F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    return-object v0
.end method


# virtual methods
.method public a(II)V
    .locals 2

    int-to-float p1, p1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/f/a;->a:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    int-to-float v0, p2

    iget v1, p0, Lcom/qiniu/droid/shortvideo/f/a;->b:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/qiniu/droid/shortvideo/f/a;->a:F

    int-to-float p1, p2

    iput p1, p0, Lcom/qiniu/droid/shortvideo/f/a;->b:F

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/f/a;->b()V

    return-void
.end method

.method public a()[F
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/f/a;->e:[F

    return-object v0
.end method

.method protected abstract b()V
.end method

.method public b(II)V
    .locals 2

    int-to-float p1, p1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/f/a;->c:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    int-to-float v0, p2

    iget v1, p0, Lcom/qiniu/droid/shortvideo/f/a;->d:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/qiniu/droid/shortvideo/f/a;->c:F

    int-to-float p1, p2

    iput p1, p0, Lcom/qiniu/droid/shortvideo/f/a;->d:F

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/f/a;->b()V

    return-void
.end method
