.class public Lcom/qiniu/droid/shortvideo/j/c;
.super Ljava/lang/Object;
.source "ImageRenderer.java"


# instance fields
.field private a:Lcom/qiniu/droid/shortvideo/j/a;

.field private b:Lcom/qiniu/droid/shortvideo/g/a;

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/j/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/c;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/c;->c:I

    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/c;Lcom/qiniu/droid/shortvideo/g/a;)Lcom/qiniu/droid/shortvideo/g/a;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/c;->b:Lcom/qiniu/droid/shortvideo/g/a;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/j/c;->b()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/j/c;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/c;->d:I

    return p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/j/c;)Lcom/qiniu/droid/shortvideo/g/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/c;->b:Lcom/qiniu/droid/shortvideo/g/a;

    return-object p0
.end method

.method private b()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->b:Lcom/qiniu/droid/shortvideo/g/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    :cond_0
    new-instance v0, Lcom/qiniu/droid/shortvideo/g/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/g/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->b:Lcom/qiniu/droid/shortvideo/g/a;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/c;->c:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/j/c;->d:I

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/g/a;->a(II)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->b:Lcom/qiniu/droid/shortvideo/g/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->b()V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/j/c;)Lcom/qiniu/droid/shortvideo/j/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/j/c$c;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/j/c$c;-><init>(Lcom/qiniu/droid/shortvideo/j/c;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->d()V

    return-void
.end method

.method public a(II)V
    .locals 2

    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->c:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->d:I

    if-ne v0, p2, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/j/c$a;

    invoke-direct {v1, p0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/c$a;-><init>(Lcom/qiniu/droid/shortvideo/j/c;II)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(IJ)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/j/c$b;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/qiniu/droid/shortvideo/j/c$b;-><init>(Lcom/qiniu/droid/shortvideo/j/c;IJ)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method public a(Landroid/view/Surface;Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Landroid/view/Surface;Z)V

    return-void
.end method

.method public a(Ljava/lang/Object;Z)Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Object;Z)V

    const/4 p1, 0x1

    return p1
.end method
