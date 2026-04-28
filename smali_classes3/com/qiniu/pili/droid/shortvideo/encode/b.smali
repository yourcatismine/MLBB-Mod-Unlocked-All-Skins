.class public Lcom/qiniu/pili/droid/shortvideo/encode/b;
.super Ljava/lang/Object;
.source "GIFEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/encode/b$a;,
        Lcom/qiniu/pili/droid/shortvideo/encode/b$b;
    }
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:Z

.field private j:Ljava/io/OutputStream;

.field private k:Landroid/graphics/Bitmap;

.field private l:[B

.field private m:[B

.field private n:I

.field private o:[B

.field private p:[Z

.field private q:I

.field private r:I

.field private s:Z

.field private t:Z

.field private u:Z

.field private v:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->d:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->e:I

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->g:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->h:I

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->i:Z

    const/16 v2, 0x100

    new-array v2, v2, [Z

    iput-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->p:[Z

    const/4 v2, 0x7

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->q:I

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->r:I

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->s:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->t:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->u:Z

    const/16 v0, 0xa

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->v:I

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private b(I)I
    .locals 9

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->o:[B

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x0

    shr-int/2addr p1, v3

    and-int/lit16 p1, p1, 0xff

    array-length v0, v0

    const/high16 v4, 0x1000000

    const/4 v4, 0x0

    const/high16 v5, 0x1000000

    :goto_0
    if-ge v3, v0, :cond_2

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->o:[B

    add-int/lit8 v7, v3, 0x1

    aget-byte v3, v6, v3

    and-int/lit16 v3, v3, 0xff

    sub-int v3, v1, v3

    add-int/lit8 v8, v7, 0x1

    aget-byte v7, v6, v7

    and-int/lit16 v7, v7, 0xff

    sub-int v7, v2, v7

    aget-byte v6, v6, v8

    and-int/lit16 v6, v6, 0xff

    sub-int v6, p1, v6

    mul-int v3, v3, v3

    mul-int v7, v7, v7

    add-int/2addr v3, v7

    mul-int v6, v6, v6

    add-int/2addr v3, v6

    div-int/lit8 v6, v8, 0x3

    iget-object v7, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->p:[Z

    aget-boolean v7, v7, v6

    if-eqz v7, :cond_1

    if-ge v3, v5, :cond_1

    move v5, v3

    move v4, v6

    :cond_1
    add-int/lit8 v3, v8, 0x1

    goto :goto_0

    :cond_2
    return v4
.end method

.method private b()V
    .locals 8

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->l:[B

    array-length v1, v0

    div-int/lit8 v2, v1, 0x3

    new-array v3, v2, [B

    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->m:[B

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/encode/b$b;

    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->v:I

    invoke-direct {v3, p0, v0, v1, v4}, Lcom/qiniu/pili/droid/shortvideo/encode/b$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/encode/b;[BII)V

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/encode/b$b;->d()[B

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->o:[B

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->o:[B

    array-length v5, v4

    if-ge v1, v5, :cond_0

    aget-byte v5, v4, v1

    add-int/lit8 v6, v1, 0x2

    aget-byte v7, v4, v6

    aput-byte v7, v4, v1

    aput-byte v5, v4, v6

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->p:[Z

    div-int/lit8 v5, v1, 0x3

    aput-boolean v0, v4, v5

    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    if-ge v0, v2, :cond_1

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->l:[B

    add-int/lit8 v5, v1, 0x1

    aget-byte v1, v4, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v6, v5, 0x1

    aget-byte v5, v4, v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v7, v6, 0x1

    aget-byte v4, v4, v6

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v1, v5, v4}, Lcom/qiniu/pili/droid/shortvideo/encode/b$b;->a(III)I

    move-result v1

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->p:[Z

    const/4 v5, 0x1

    aput-boolean v5, v4, v1

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->m:[B

    int-to-byte v1, v1

    aput-byte v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    move v1, v7

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->l:[B

    const/16 v0, 0x8

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->n:I

    const/4 v0, 0x7

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->q:I

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->e:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b(I)I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->f:I

    :cond_2
    return-void
.end method

.method private b(Landroid/graphics/Bitmap;)[I
    .locals 9

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    mul-int v0, v6, v7

    new-array v8, v0, [I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, v8

    move v3, v6

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    return-object v8
.end method

.method private c()V
    .locals 7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->k:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->k:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a:I

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b:I

    if-eq v1, v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->k:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->k:Landroid/graphics/Bitmap;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->k:Landroid/graphics/Bitmap;

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b(Landroid/graphics/Bitmap;)[I

    move-result-object v0

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x3

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->l:[B

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    aget v2, v0, v1

    mul-int/lit8 v3, v1, 0x3

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->l:[B

    add-int/lit8 v5, v3, 0x1

    shr-int/lit8 v6, v2, 0x0

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v4, v3

    add-int/lit8 v3, v5, 0x1

    shr-int/lit8 v6, v2, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    shr-int/lit8 v2, v2, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v4, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private c(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    and-int/lit16 v1, p1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method private d()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/16 v1, 0xf9

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->e:I

    const/4 v1, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x2

    :goto_0
    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->r:I

    if-ltz v4, :cond_1

    and-int/lit8 v1, v4, 0x7

    :cond_1
    shl-int/2addr v1, v2

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    or-int/2addr v1, v3

    or-int/2addr v1, v3

    or-int/2addr v0, v1

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->h:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->f:I

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method private e()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->d:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->t:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->q:I

    or-int/lit16 v1, v1, 0x80

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    :goto_0
    return-void
.end method

.method private f()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->q:I

    or-int/lit16 v1, v1, 0xf0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method private g()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    const-string v0, "NETSCAPE2.0"

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->g:I

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method private h()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->o:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->o:[B

    array-length v0, v0

    rsub-int v0, v0, 0x300

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private i()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v6, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a:I

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b:I

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->m:[B

    iget v5, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->n:I

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/encode/b;II[BI)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    invoke-virtual {v6, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 0

    div-int/lit8 p1, p1, 0xa

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->h:I

    return-void
.end method

.method public a(II)V
    .locals 1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b:I

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/16 p1, 0x140

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a:I

    :cond_0
    if-ge p2, v0, :cond_1

    const/16 p1, 0xf0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b:I

    :cond_1
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->u:Z

    return-void
.end method

.method public a(Z)V
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->g:I

    return-void
.end method

.method public a()Z
    .locals 4

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->i:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->i:Z

    const/4 v0, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    const/16 v3, 0x3b

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write(I)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->s:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :catch_0
    const/4 v2, 0x0

    :goto_0
    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->f:I

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->k:Landroid/graphics/Bitmap;

    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->l:[B

    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->m:[B

    iput-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->o:[B

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->s:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->t:Z

    return v2
.end method

.method public a(Landroid/graphics/Bitmap;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->i:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->u:Z

    if-nez v1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a(II)V

    :cond_1
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->k:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->c()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->b()V

    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->t:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->f()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->h()V

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->g:I

    if-ltz p1, :cond_2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->g()V

    :cond_2
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->d()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->e()V

    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->t:Z

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->h()V

    :cond_3
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->i()V

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->t:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :catch_0
    :cond_4
    :goto_0
    return v0
.end method

.method public a(Ljava/io/OutputStream;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->s:Z

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->j:Ljava/io/OutputStream;

    :try_start_0
    const-string p1, "GIF89a"

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/b;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :catch_0
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b;->i:Z

    return v0
.end method
