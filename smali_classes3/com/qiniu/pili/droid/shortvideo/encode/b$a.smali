.class Lcom/qiniu/pili/droid/shortvideo/encode/b$a;
.super Ljava/lang/Object;
.source "GIFEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/encode/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:[B

.field private d:I

.field private e:I

.field private f:I

.field g:I

.field h:I

.field i:I

.field j:I

.field k:[I

.field l:[I

.field m:I

.field n:I

.field o:Z

.field p:I

.field q:I

.field r:I

.field s:I

.field t:I

.field u:[I

.field v:I

.field w:[B


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/encode/b;II[BI)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0xc

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->h:I

    const/16 p1, 0x1000

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->j:I

    const/16 p1, 0x138b

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->k:[I

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->l:[I

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->m:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->n:I

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->o:Z

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    const/16 p1, 0x11

    new-array p1, p1, [I

    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->u:[I

    const/16 p1, 0x100

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->w:[B

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a:I

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b:I

    iput-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->c:[B

    const/4 p1, 0x2

    invoke-static {p1, p5}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->d:I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x3
        0x7
        0xf
        0x1f
        0x3f
        0x7f
        0xff
        0x1ff
        0x3ff
        0x7ff
        0xfff
        0x1fff
        0x3fff
        0x7fff
        0xffff
    .end array-data
.end method

.method private a()I
    .locals 3

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->e:I

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->e:I

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->c:[B

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->f:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method


# virtual methods
.method final a(I)I
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    sub-int/2addr p1, v0

    return p1
.end method

.method a(BLjava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->w:[B

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->v:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->v:I

    aput-byte p1, v0, v1

    const/16 p1, 0xfe

    if-lt v2, p1, :cond_0

    invoke-virtual {p0, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->c(Ljava/io/OutputStream;)V

    :cond_0
    return-void
.end method

.method a(ILjava/io/OutputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->p:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->o:Z

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->g:I

    invoke-virtual {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a(I)I

    move-result v1

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->i:I

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    shl-int p1, v1, p1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->q:I

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->r:I

    add-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->n:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->v:I

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a()I

    move-result p1

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->m:I

    :goto_0
    const/high16 v3, 0x10000

    if-ge v2, v3, :cond_0

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    rsub-int/lit8 v0, v0, 0x8

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->m:I

    invoke-virtual {p0, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(I)V

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->q:I

    invoke-virtual {p0, v3, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(ILjava/io/OutputStream;)V

    :goto_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_7

    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->h:I

    shl-int v4, v3, v4

    add-int/2addr v4, p1

    shl-int v5, v3, v0

    xor-int/2addr v5, p1

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->k:[I

    aget v6, v6, v5

    if-ne v6, v4, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->l:[I

    aget p1, p1, v5

    goto :goto_1

    :cond_1
    if-ltz v6, :cond_5

    sub-int v6, v2, v5

    if-nez v5, :cond_2

    const/4 v6, 0x1

    :cond_2
    sub-int/2addr v5, v6

    if-gez v5, :cond_3

    add-int/2addr v5, v2

    :cond_3
    iget-object v7, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->k:[I

    aget v7, v7, v5

    if-ne v7, v4, :cond_4

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->l:[I

    aget p1, p1, v5

    goto :goto_1

    :cond_4
    if-gez v7, :cond_2

    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(ILjava/io/OutputStream;)V

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->n:I

    iget v6, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->j:I

    if-ge p1, v6, :cond_6

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->l:[I

    add-int/lit8 v7, p1, 0x1

    iput v7, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->n:I

    aput p1, v6, v5

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->k:[I

    aput v4, p1, v5

    goto :goto_2

    :cond_6
    invoke-virtual {p0, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a(Ljava/io/OutputStream;)V

    :goto_2
    move p1, v3

    goto :goto_1

    :cond_7
    invoke-virtual {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(ILjava/io/OutputStream;)V

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->r:I

    invoke-virtual {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(ILjava/io/OutputStream;)V

    return-void
.end method

.method a(Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->m:I

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->q:I

    add-int/lit8 v1, v0, 0x2

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->n:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->o:Z

    invoke-virtual {p0, v0, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b(ILjava/io/OutputStream;)V

    return-void
.end method

.method b(I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->k:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method b(ILjava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->u:[I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    aget v1, v1, v2

    and-int/2addr v0, v1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    if-lez v2, :cond_0

    shl-int v1, p1, v2

    or-int/2addr v0, v1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    goto :goto_0

    :cond_0
    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    :goto_0
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->g:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    :goto_1
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p0, v0, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a(BLjava/io/OutputStream;)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    shr-int/2addr v0, v1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->n:I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->i:I

    if-gt v0, v2, :cond_2

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->o:Z

    if-eqz v0, :cond_5

    :cond_2
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->o:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->p:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->g:I

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a(I)I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->i:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->o:Z

    goto :goto_2

    :cond_3
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->g:I

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->h:I

    if-ne v0, v2, :cond_4

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->j:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->i:I

    goto :goto_2

    :cond_4
    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a(I)I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->i:I

    :cond_5
    :goto_2
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->r:I

    if-ne p1, v0, :cond_7

    :goto_3
    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    if-lez p1, :cond_6

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    invoke-virtual {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a(BLjava/io/OutputStream;)V

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    shr-int/2addr p1, v1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->s:I

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->t:I

    goto :goto_3

    :cond_6
    invoke-virtual {p0, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->c(Ljava/io/OutputStream;)V

    :cond_7
    return-void
.end method

.method b(Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->d:I

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a:I

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->b:I

    mul-int v0, v0, v1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->e:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->f:I

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->d:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->a(ILjava/io/OutputStream;)V

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method c(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->v:I

    if-lez v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->w:[B

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->v:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    iput v2, p0, Lcom/qiniu/pili/droid/shortvideo/encode/b$a;->v:I

    :cond_0
    return-void
.end method
