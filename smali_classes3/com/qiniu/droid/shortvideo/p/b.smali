.class public Lcom/qiniu/droid/shortvideo/p/b;
.super Lcom/qiniu/droid/shortvideo/p/k;
.source "GifProcessor.java"


# instance fields
.field private A:I

.field private B:I

.field private C:J

.field private D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

.field private E:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private F:Lcom/qiniu/droid/shortvideo/p/d;

.field private G:Lcom/qiniu/droid/shortvideo/k/a;

.field private y:I

.field private z:I


# direct methods
.method public constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/k;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->B:I

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    return-void
.end method

.method private s()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v1, v2

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public a(IJ)I
    .locals 6

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->C:J

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-eqz v5, :cond_0

    sub-long v0, p2, v0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/k/a;->c()I

    move-result v2

    int-to-long v2, v2

    cmp-long v5, v0, v2

    if-ltz v5, :cond_3

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->A:I

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/k/a;->f()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/d;->a(Landroid/graphics/Bitmap;)I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/k/a;->a()V

    :cond_1
    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->B:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->A:I

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    :goto_0
    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->B:I

    iput-wide p2, p0, Lcom/qiniu/droid/shortvideo/p/b;->C:J

    :cond_3
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->B:I

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p2, p1, p3, v4}, Lcom/qiniu/droid/shortvideo/p/d;->a(IIZ)I

    move-result p1

    return p1
.end method

.method public a(II)Z
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/p/b;->y:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/p/b;->z:I

    invoke-super {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    move-result p1

    return p1
.end method

.method public o()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "release +"

    const-string v2, "GifProcessor"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->o()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/p/b;->s()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->B:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->C:J

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "release -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public p()Z
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setup +"

    const-string v2, "GifProcessor"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->E:Ljava/util/List;

    new-instance v0, Lcom/qiniu/droid/shortvideo/k/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/k/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    new-instance v0, Ljava/io/File;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v0, v3, v1}, Lcom/qiniu/droid/shortvideo/k/a;->a(Ljava/io/InputStream;I)I

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/k/a;->e()I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->A:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/k/a;->a()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/k/a;->f()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/p/b;->G:Lcom/qiniu/droid/shortvideo/k/a;

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/k/a;->f()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-direct {v0, v1, v3}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(II)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getRotation()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->a(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getAlpha()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getX()F

    move-result v1

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getY()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getHeight()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getWidth()F

    move-result v1

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/p/b;->D:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;->getHeight()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/qiniu/droid/shortvideo/p/d;->c(FF)V

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/p/b;->y:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/p/b;->z:I

    invoke-virtual {v0, v1, v3}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/b;->F:Lcom/qiniu/droid/shortvideo/p/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->m:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setup -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    return v1
.end method
