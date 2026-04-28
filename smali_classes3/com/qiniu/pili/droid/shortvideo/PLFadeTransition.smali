.class public Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;
.super Lcom/qiniu/pili/droid/shortvideo/PLTransition;
.source "PLFadeTransition.java"


# instance fields
.field private c:F

.field private d:F


# direct methods
.method public constructor <init>(JJFF)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/PLTransition;-><init>(JJ)V

    iput p5, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->c:F

    iput p6, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->d:F

    return-void
.end method


# virtual methods
.method public a(J)F
    .locals 8

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b:J

    const-wide/32 v2, 0xf4240

    mul-long v0, v0, v2

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a:J

    mul-long v4, v4, v2

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a()J

    move-result-wide v6

    mul-long v6, v6, v2

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v6

    if-gtz v2, :cond_1

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->c:F

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->d:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    sub-long/2addr p1, v0

    long-to-float p1, p1

    mul-float v2, v2, p1

    long-to-float p1, v4

    div-float/2addr v2, p1

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->c:F

    iget p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->d:F

    cmpg-float p2, p1, p2

    if-gez p2, :cond_0

    add-float/2addr p1, v2

    goto :goto_0

    :cond_0
    sub-float/2addr p1, v2

    :goto_0
    return p1

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    return p1
.end method

.method public a(Landroid/view/View;)Landroid/animation/Animator;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [F

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->c:F

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLFadeTransition;->d:F

    const/4 v2, 0x1

    aput v1, v0, v2

    const-string v1, "alpha"

    invoke-static {p1, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    return-object p1
.end method
