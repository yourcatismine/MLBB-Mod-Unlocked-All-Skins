.class public Lcom/qiniu/droid/shortvideo/n/f;
.super Lcom/qiniu/droid/shortvideo/n/e;
.source "PBufferSurface.java"


# direct methods
.method public constructor <init>(Lcom/qiniu/droid/shortvideo/n/d;II)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/n/e;-><init>(Lcom/qiniu/droid/shortvideo/n/d;)V

    if-lez p2, :cond_0

    if-lez p3, :cond_0

    invoke-virtual {p0, p2, p3}, Lcom/qiniu/droid/shortvideo/n/e;->a(II)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p2, "width and height should larger than 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public d()V
    .locals 0

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/n/e;->b()V

    return-void
.end method
