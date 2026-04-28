.class public Lcom/qiniu/droid/shortvideo/p/j;
.super Lcom/qiniu/droid/shortvideo/p/k;
.source "TextureMixProcessor.java"


# instance fields
.field private A:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

.field private B:Lcom/qiniu/droid/shortvideo/p/d;

.field private C:Lcom/qiniu/droid/shortvideo/p/d;

.field private y:I

.field private z:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    return-void
.end method


# virtual methods
.method public a(IIZ)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    invoke-virtual {p3, v2, p2, v1}, Lcom/qiniu/droid/shortvideo/p/d;->a(IIZ)I

    move-result p2

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {p3, p2, p1, v0}, Lcom/qiniu/droid/shortvideo/p/d;->a(IIZ)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    invoke-virtual {p3, v2, p1, v1}, Lcom/qiniu/droid/shortvideo/p/d;->a(IIZ)I

    move-result p1

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {p3, p1, p2, v0}, Lcom/qiniu/droid/shortvideo/p/d;->a(IIZ)I

    move-result p1

    :goto_0
    return p1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/j;->A:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    return-void
.end method

.method public a(II)Z
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/j;->y:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/j;->z:I

    invoke-super {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    move-result p1

    return p1
.end method

.method public o()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    return-void
.end method

.method public p()Z
    .locals 6

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->A:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getCameraVideoRect()Landroid/graphics/Rect;

    move-result-object v0

    new-instance v1, Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(II)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/j;->y:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/j;->z:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int v0, v3, v0

    int-to-float v0, v0

    int-to-float v3, v3

    div-float/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->b(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->c(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/j;->y:I

    iget v4, p0, Lcom/qiniu/droid/shortvideo/p/j;->z:I

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->B:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->A:Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixSetting;->getSampleVideoRect()Landroid/graphics/Rect;

    move-result-object v0

    new-instance v3, Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-direct {v3, v4, v5}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(II)V

    iput-object v3, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, p0, Lcom/qiniu/droid/shortvideo/p/j;->y:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    iget v5, p0, Lcom/qiniu/droid/shortvideo/p/j;->z:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int v0, v5, v0

    int-to-float v0, v0

    int-to-float v5, v5

    div-float/2addr v0, v5

    invoke-virtual {v3, v4, v0}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->b(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0, v2}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->c(Z)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/p/j;->y:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/j;->z:I

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/j;->C:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    return v1
.end method
