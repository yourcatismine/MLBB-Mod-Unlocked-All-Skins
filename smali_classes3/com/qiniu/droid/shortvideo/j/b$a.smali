.class Lcom/qiniu/droid/shortvideo/j/b$a;
.super Ljava/lang/Object;
.source "ImageBufferReader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/b;->a(III)Ljava/nio/ByteBuffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:[Ljava/nio/ByteBuffer;

.field final synthetic d:I

.field final synthetic e:Lcom/qiniu/droid/shortvideo/j/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/b;II[Ljava/nio/ByteBuffer;I)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->e:Lcom/qiniu/droid/shortvideo/j/b;

    iput p2, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->a:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->b:I

    iput-object p4, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->c:[Ljava/nio/ByteBuffer;

    iput p5, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->e:Lcom/qiniu/droid/shortvideo/j/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/b;->a(Lcom/qiniu/droid/shortvideo/j/b;)Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->e:Lcom/qiniu/droid/shortvideo/j/b;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->a:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->b:I

    invoke-direct {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;-><init>(II)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/b;->a(Lcom/qiniu/droid/shortvideo/j/b;Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;)Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->c:[Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->e:Lcom/qiniu/droid/shortvideo/j/b;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/j/b;->a(Lcom/qiniu/droid/shortvideo/j/b;)Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    move-result-object v1

    iget v2, p0, Lcom/qiniu/droid/shortvideo/j/b$a;->d:I

    invoke-virtual {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-void
.end method
