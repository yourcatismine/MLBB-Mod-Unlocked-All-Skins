.class Lcom/qiniu/droid/shortvideo/t/a$d;
.super Ljava/lang/Object;
.source "MultiImageComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/t/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "d"
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/t/a;


# direct methods
.method private constructor <init>(Lcom/qiniu/droid/shortvideo/t/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$d;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/droid/shortvideo/t/a;Lcom/qiniu/droid/shortvideo/t/a$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/t/a$d;-><init>(Lcom/qiniu/droid/shortvideo/t/a;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 0

    if-nez p7, :cond_1

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/t/a$d;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/t/a;->g(Lcom/qiniu/droid/shortvideo/t/a;)J

    move-result-wide p3

    cmp-long p7, p5, p3

    if-gez p7, :cond_1

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/t/a$d;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/t/a;->b(Lcom/qiniu/droid/shortvideo/t/a;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/t/a$d;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/t/a;->c(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p3

    invoke-virtual {p3, p1, p2, p5, p6}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$d;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/t/a;->j(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a$d;->a:Lcom/qiniu/droid/shortvideo/t/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/t/a;->c(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :goto_1
    return-void
.end method
