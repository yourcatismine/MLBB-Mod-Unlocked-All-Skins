.class Lcom/qiniu/droid/shortvideo/j/d$a;
.super Ljava/lang/Object;
.source "ImageTexture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/d;->a(Ljava/lang/Object;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/j/d;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/d;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->a(Lcom/qiniu/droid/shortvideo/j/d;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/j/d;->b(Lcom/qiniu/droid/shortvideo/j/d;I)I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/j/d;->c(Lcom/qiniu/droid/shortvideo/j/d;I)I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/j/d;->b(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->c(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v2

    mul-int v1, v1, v2

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v2, v3, :cond_0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/j/d;->b(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/j/d;->c(Lcom/qiniu/droid/shortvideo/j/d;)I

    move-result v4

    const/16 v5, 0x1908

    invoke-static {v1, v3, v4, v5}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/nio/ByteBuffer;III)I

    move-result v1

    invoke-static {v2, v1}, Lcom/qiniu/droid/shortvideo/j/d;->d(Lcom/qiniu/droid/shortvideo/j/d;I)I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/d$a;->a:Lcom/qiniu/droid/shortvideo/j/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/d;->e(Lcom/qiniu/droid/shortvideo/j/d;)V

    return-void
.end method
