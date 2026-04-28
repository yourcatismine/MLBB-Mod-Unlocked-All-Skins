.class public Lcom/qiniu/droid/shortvideo/j/b;
.super Ljava/lang/Object;
.source "ImageBufferReader.java"


# instance fields
.field private a:Lcom/qiniu/droid/shortvideo/j/a;

.field private b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/j/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/b;)Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/j/b;->b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/j/b;Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;)Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/b;->b:Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    return-object p1
.end method


# virtual methods
.method public a(III)Ljava/nio/ByteBuffer;
    .locals 10

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    const/4 v7, 0x0

    aput-object v1, v0, v7

    iget-object v8, p0, Lcom/qiniu/droid/shortvideo/j/b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v9, Lcom/qiniu/droid/shortvideo/j/b$a;

    move-object v1, v9

    move-object v2, p0

    move v3, p2

    move v4, p3

    move-object v5, v0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/j/b$a;-><init>(Lcom/qiniu/droid/shortvideo/j/b;II[Ljava/nio/ByteBuffer;I)V

    invoke-virtual {v8, v9}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    aget-object p1, v0, v7

    return-object p1
.end method

.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/j/b$b;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/j/b$b;-><init>(Lcom/qiniu/droid/shortvideo/j/b;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->d()V

    return-void
.end method

.method public a(Ljava/lang/Object;Z)Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Object;Z)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/j/b;->a:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/j/a;->a()V

    const/4 p1, 0x1

    return p1
.end method
