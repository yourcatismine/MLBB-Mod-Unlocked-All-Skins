.class public Lcom/qiniu/droid/shortvideo/p/h;
.super Lcom/qiniu/droid/shortvideo/p/k;
.source "TextureFadeProcessor.java"


# instance fields
.field private A:J

.field private B:J

.field private y:Lcom/qiniu/droid/shortvideo/p/e;

.field private z:Lcom/qiniu/droid/shortvideo/p/e;


# direct methods
.method public constructor <init>(J)V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->B:J

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->A:J

    new-instance p1, Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/p/e;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    new-instance p1, Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/p/e;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    return-void
.end method

.method private a(J)F
    .locals 6

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->B:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0xf4240

    div-long/2addr p1, v0

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->A:J

    const-wide/16 v2, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    long-to-float p1, p1

    long-to-float p2, v0

    div-float/2addr p1, p2

    :goto_0
    cmpl-float p2, p1, v4

    if-lez p2, :cond_1

    goto :goto_1

    :cond_1
    move v4, p1

    :goto_1
    return v4
.end method

.method private a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V
    .locals 7

    const v0, 0x8006

    invoke-static {v0, v0}, Landroid/opengl/GLES20;->glBlendEquationSeparate(II)V

    const/4 v0, 0x1

    const/16 v1, 0x303

    invoke-static {v0, v1, v0, v0}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    iget v5, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    const/4 v4, 0x0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/p/e;->a(IF[FIZ)I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    return-void
.end method

.method private b(J)F
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/h;->a(J)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, p1

    return p2
.end method

.method private c(J)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/h;->a(J)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public a(IIJ)I
    .locals 6

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-gtz p2, :cond_0

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p2, p1, v0, v1}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    return p1

    :cond_0
    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/p/h;->A:J

    invoke-static {v2, v3}, Lcom/qiniu/droid/shortvideo/u/k;->b(J)J

    move-result-wide v2

    cmp-long v4, v2, p3

    if-gez v4, :cond_1

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p2, p1, v0, v1}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    return p1

    :cond_1
    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/p/h;->B:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_2

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/qiniu/droid/shortvideo/p/h;->B:J

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->a(J)F

    move-result v2

    invoke-direct {p0, v0, p1, v2, v1}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->b(J)F

    move-result p3

    const/4 p4, 0x0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    return p1
.end method

.method public a(IIJZ)I
    .locals 6

    if-eqz p5, :cond_0

    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/p/h;->B:J

    :cond_0
    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->B:J

    const-wide/16 v2, -0x1

    const/high16 p5, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p3, "TextureFadeProcessor"

    const-string p4, "no first frame to process!"

    invoke-virtual {p1, p3, p4}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p1, p2, p5, v4}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    return p1

    :cond_1
    invoke-direct {p0, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->c(J)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p1, p2, p5, v4}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    return p1

    :cond_2
    if-lez p1, :cond_3

    iget-object p5, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->b(J)F

    move-result v0

    invoke-direct {p0, p5, p1, v0, v4}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->a(J)F

    move-result p3

    const/4 p4, 0x0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-direct {p0, p3, p4}, Lcom/qiniu/droid/shortvideo/p/h;->a(J)F

    move-result p3

    invoke-direct {p0, p1, p2, p3, v4}, Lcom/qiniu/droid/shortvideo/p/h;->a(Lcom/qiniu/droid/shortvideo/p/e;IFZ)V

    :goto_0
    iget p1, p0, Lcom/qiniu/droid/shortvideo/p/k;->x:I

    return p1
.end method

.method public a(II)Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v1, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    move-result v1

    invoke-super {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    move-result p1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public a(IIIILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z
    .locals 2

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne p5, v0, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v1, p1, p2, v0}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    move-result p1

    :goto_0
    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne p5, p2, :cond_1

    iget-object p5, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {p5, p3, p4, p2}, Lcom/qiniu/droid/shortvideo/p/g;->a(IILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    move-result p2

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    move-result p2

    :goto_1
    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    move-result p3

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-eqz p3, :cond_2

    const/4 p1, 0x1

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    return p1
.end method

.method public o()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    return-void
.end method

.method public p()Z
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/h;->y:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/h;->z:Lcom/qiniu/droid/shortvideo/p/e;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    move-result v1

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    move-result v2

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
