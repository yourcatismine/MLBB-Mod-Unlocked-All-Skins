.class public Lcom/qiniu/pili/droid/shortvideo/PLPaintView;
.super Landroid/view/View;
.source "PLPaintView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;
    }
.end annotation


# instance fields
.field private a:Landroid/graphics/Bitmap;

.field private b:Landroid/graphics/Canvas;

.field private c:Landroid/graphics/Paint;

.field private d:Landroid/graphics/Path;

.field private e:Z

.field private f:I

.field private g:I

.field private h:F

.field private i:F

.field private j:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->d:Landroid/graphics/Path;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->e:Z

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->j:Ljava/util/LinkedList;

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->f:I

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->g:I

    return-void
.end method

.method private a()V
    .locals 7

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->f:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    if-ge v2, v0, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    iget v6, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->g:I

    if-eqz v6, :cond_1

    if-ge v6, v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v5, :cond_2

    move v0, v2

    :cond_2
    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->f:I

    if-eqz v3, :cond_3

    move v1, v6

    :cond_3
    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->g:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->a:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->a:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->b:Landroid/graphics/Canvas;

    return-void
.end method

.method private b()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method private c()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->j:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->j:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->b:Landroid/graphics/Canvas;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;->b()Landroid/graphics/Path;

    move-result-object v3

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;->a()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1
    return-void
.end method

.method private d()V
    .locals 3

    new-instance v0, Landroid/graphics/Path;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->d:Landroid/graphics/Path;

    invoke-direct {v0, v1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    new-instance v1, Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;

    invoke-direct {v2, p0, v1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;Landroid/graphics/Paint;Landroid/graphics/Path;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->j:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->j:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->e:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    const/4 v4, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v4, :cond_5

    const/4 v5, 0x2

    if-eq v0, v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    if-ne p1, v4, :cond_2

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->a:Landroid/graphics/Bitmap;

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->a()V

    :cond_3
    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->h:F

    sub-float p1, v1, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->i:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x40400000    # 3.0f

    cmpl-float p1, p1, v3

    if-gez p1, :cond_4

    cmpl-float p1, v0, v3

    if-ltz p1, :cond_7

    :cond_4
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->d:Landroid/graphics/Path;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->h:F

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->i:F

    add-float v5, v1, v0

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float v7, v2, v3

    div-float/2addr v7, v6

    invoke-virtual {p1, v0, v3, v5, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->b:Landroid/graphics/Canvas;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->d:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->h:F

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->i:F

    goto :goto_0

    :cond_5
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->d()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->d:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    goto :goto_0

    :cond_6
    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->h:F

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->i:F

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->d:Landroid/graphics/Path;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    :cond_7
    :goto_0
    return v4
.end method

.method public setPaint(Landroid/graphics/Paint;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    return-void
.end method

.method public setPaintColor(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setPaintEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->e:Z

    return-void
.end method

.method public setPaintSize(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public undo()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->j:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->j:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;->c()V

    return-void
.end method
