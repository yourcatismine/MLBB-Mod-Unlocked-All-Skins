.class public Lcom/qiniu/droid/shortvideo/p/m;
.super Lcom/qiniu/droid/shortvideo/p/d;
.source "TransitionSticker.java"


# instance fields
.field private K:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLTransition;",
            ">;"
        }
    .end annotation
.end field

.field private L:F

.field private M:F

.field private N:F

.field private O:F


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(Landroid/graphics/Bitmap;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/m;->K:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a(IJ)I
    .locals 9

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->K:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLTransition;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b()J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    mul-long v2, v2, v4

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a()J

    move-result-wide v6

    mul-long v6, v6, v4

    cmp-long v4, v2, p2

    if-gtz v4, :cond_2

    cmp-long v2, v6, p2

    if-ltz v2, :cond_2

    instance-of v2, v1, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;

    if-eqz v2, :cond_1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;

    invoke-virtual {v1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->a(J)F

    move-result v1

    invoke-virtual {p0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    goto :goto_0

    :cond_1
    instance-of v2, v1, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/d;->z:F

    neg-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    iget v5, p0, Lcom/qiniu/droid/shortvideo/p/d;->y:F

    iget v6, p0, Lcom/qiniu/droid/shortvideo/p/g;->c:I

    int-to-float v6, v6

    iget v7, p0, Lcom/qiniu/droid/shortvideo/p/g;->d:I

    int-to-float v7, v7

    div-float v8, v6, v7

    div-float/2addr v5, v8

    add-float/2addr v5, v3

    div-float/2addr v5, v4

    mul-float v6, v6, v4

    div-float/2addr v6, v7

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;

    invoke-virtual {v1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->b(J)F

    move-result v3

    sub-float/2addr v3, v2

    mul-float v3, v3, v4

    iput v3, p0, Lcom/qiniu/droid/shortvideo/p/m;->M:F

    invoke-virtual {v1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->a(J)F

    move-result v1

    sub-float/2addr v1, v5

    mul-float v1, v1, v6

    iput v1, p0, Lcom/qiniu/droid/shortvideo/p/m;->L:F

    goto :goto_0

    :cond_2
    instance-of v1, v1, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput v1, p0, Lcom/qiniu/droid/shortvideo/p/m;->O:F

    iput v1, p0, Lcom/qiniu/droid/shortvideo/p/m;->N:F

    iput v1, p0, Lcom/qiniu/droid/shortvideo/p/m;->M:F

    iput v1, p0, Lcom/qiniu/droid/shortvideo/p/m;->L:F

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p1}, Lcom/qiniu/droid/shortvideo/p/d;->b(I)I

    move-result p1

    return p1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLTransition;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->K:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected b()V
    .locals 5

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/d;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/m;->O:F

    neg-float v1, v1

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/m;->N:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v3, v1, v2, v4}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/g;->j:[F

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/m;->L:F

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/m;->M:F

    neg-float v2, v2

    invoke-static {v0, v3, v1, v2, v4}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->M:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->N:F

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->L:F

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->O:F

    return-void
.end method

.method public o()V
    .locals 1

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->K:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/m;->K:Ljava/util/List;

    return-void
.end method
