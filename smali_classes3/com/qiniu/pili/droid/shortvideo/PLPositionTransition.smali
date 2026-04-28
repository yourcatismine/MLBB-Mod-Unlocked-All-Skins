.class public Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;
.super Lcom/qiniu/pili/droid/shortvideo/PLTransition;
.source "PLPositionTransition.java"


# instance fields
.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:I


# direct methods
.method public constructor <init>(JJIIII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/PLTransition;-><init>(JJ)V

    iput p5, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->c:I

    iput p6, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->d:I

    iput p7, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->e:I

    iput p8, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->f:I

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

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->c:I

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->e:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    sub-long/2addr p1, v0

    long-to-float p1, p1

    long-to-float p2, v4

    div-float/2addr p1, p2

    mul-float v2, v2, p1

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->c:I

    iget p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->e:I

    if-ge p1, p2, :cond_0

    int-to-float p1, p1

    add-float/2addr p1, v2

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    sub-float/2addr p1, v2

    :goto_0
    iget p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->g:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public a(Landroid/view/View;)Landroid/animation/Animator;
    .locals 7

    const/4 v0, 0x2

    new-array v1, v0, [F

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->c:I

    int-to-float v2, v2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->e:I

    int-to-float v2, v2

    const/4 v4, 0x1

    aput v2, v1, v4

    const-string/jumbo v2, "translationX"

    invoke-static {p1, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    new-array v2, v0, [F

    iget v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->d:I

    int-to-float v5, v5

    aput v5, v2, v3

    iget v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->f:I

    int-to-float v5, v5

    aput v5, v2, v4

    const-string/jumbo v5, "translationY"

    invoke-static {p1, v5, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a:J

    invoke-virtual {v1, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b:J

    invoke-virtual {v1, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a:J

    invoke-virtual {p1, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b:J

    invoke-virtual {p1, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v0, v0, [Landroid/animation/Animator;

    aput-object v1, v0, v3

    aput-object p1, v0, v4

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    return-object v2
.end method

.method public a(II)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->g:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->h:I

    return-void
.end method

.method public b(J)F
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

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->d:I

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->f:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    sub-long/2addr p1, v0

    long-to-float p1, p1

    long-to-float p2, v4

    div-float/2addr p1, p2

    mul-float v2, v2, p1

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->d:I

    iget p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->f:I

    if-ge p1, p2, :cond_0

    int-to-float p1, p1

    add-float/2addr p1, v2

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    sub-float/2addr p1, v2

    :goto_0
    iget p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPositionTransition;->h:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
