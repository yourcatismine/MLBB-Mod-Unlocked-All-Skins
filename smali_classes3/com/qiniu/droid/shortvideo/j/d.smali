.class public Lcom/qiniu/droid/shortvideo/j/d;
.super Ljava/lang/Object;
.source "ImageTexture.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:Lcom/qiniu/droid/shortvideo/j/a;

.field private g:Lcom/qiniu/droid/shortvideo/h/b;

.field private h:Lcom/qiniu/droid/shortvideo/h/a;

.field private i:I

.field private j:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/j/d;->b:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/j/d;->c:I

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/d;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->j:I

    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/h/a;)Lcom/qiniu/droid/shortvideo/h/a;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->h:Lcom/qiniu/droid/shortvideo/h/a;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/d;Lcom/qiniu/droid/shortvideo/h/b;)Lcom/qiniu/droid/shortvideo/h/b;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->g:Lcom/qiniu/droid/shortvideo/h/b;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/d;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->a:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/j/d;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->d:I

    return p0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/j/d;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->d:I

    return p1
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/j/d;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->e:I

    return p0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/j/d;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->e:I

    return p1
.end method

.method private c()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d;->f:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/j/d$c;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/j/d$c;-><init>(Lcom/qiniu/droid/shortvideo/j/d;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/j/d;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->i:I

    return p0
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/j/d;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->i:I

    return p1
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/j/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/j/d;->c()V

    return-void
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->h:Lcom/qiniu/droid/shortvideo/h/a;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/h/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->g:Lcom/qiniu/droid/shortvideo/h/b;

    return-object p0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/j/d;)Lcom/qiniu/droid/shortvideo/j/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->f:Lcom/qiniu/droid/shortvideo/j/a;

    return-object p0
.end method

.method static synthetic i(Lcom/qiniu/droid/shortvideo/j/d;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->b:I

    return p0
.end method

.method static synthetic j(Lcom/qiniu/droid/shortvideo/j/d;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/j/d;->c:I

    return p0
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/d;->j:I

    return v0
.end method

.method public a(II)V
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/d;->b:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/qiniu/droid/shortvideo/j/d;->c:I

    if-ne v0, p2, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->b:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/j/d;->c:I

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/j/d;->c()V

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/j/d;->a:Ljava/lang/String;

    new-instance p2, Lcom/qiniu/droid/shortvideo/j/a;

    invoke-direct {p2}, Lcom/qiniu/droid/shortvideo/j/a;-><init>()V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/j/d;->f:Lcom/qiniu/droid/shortvideo/j/a;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Object;Z)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->f:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/j/a;->a()V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/j/d;->f:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance p2, Lcom/qiniu/droid/shortvideo/j/d$a;

    invoke-direct {p2, p0}, Lcom/qiniu/droid/shortvideo/j/d$a;-><init>(Lcom/qiniu/droid/shortvideo/j/d;)V

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d;->f:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/j/d$b;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/j/d$b;-><init>(Lcom/qiniu/droid/shortvideo/j/d;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method
