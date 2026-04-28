.class Lcom/qiniu/pili/droid/shortvideo/core/t$b;
.super Ljava/lang/Object;
.source "ViewRecorderCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/t;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/t;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/t;Lcom/qiniu/pili/droid/shortvideo/core/t$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/t$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/t;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    new-instance v0, Lcom/qiniu/droid/shortvideo/a/d;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/a/d;-><init>()V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v1, v1, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/a/d;->a(I)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v1, v1, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v2, v2, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v3, v3, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->isHWCodecEnabled()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-nez v3, :cond_0

    new-instance v3, Landroid/graphics/SurfaceTexture;

    invoke-direct {v3, v4}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    new-instance v6, Landroid/view/Surface;

    invoke-direct {v6, v3}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object v7, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iput-object v6, v7, Lcom/qiniu/pili/droid/shortvideo/core/e;->Y:Landroid/view/Surface;

    goto :goto_0

    :cond_0
    move-object v3, v5

    move-object v6, v3

    :goto_0
    new-instance v7, Lcom/qiniu/droid/shortvideo/n/d;

    const/4 v8, 0x1

    invoke-direct {v7, v5, v8}, Lcom/qiniu/droid/shortvideo/n/d;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v9, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v9, v9, Lcom/qiniu/pili/droid/shortvideo/core/e;->Y:Landroid/view/Surface;

    invoke-direct {v8, v7, v9, v4}, Lcom/qiniu/droid/shortvideo/n/g;-><init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V

    invoke-virtual {v8}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    new-instance v9, Lcom/qiniu/droid/shortvideo/o/d;

    invoke-direct {v9}, Lcom/qiniu/droid/shortvideo/o/d;-><init>()V

    iget-object v10, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    invoke-static {v10}, Lcom/qiniu/pili/droid/shortvideo/core/t;->a(Lcom/qiniu/pili/droid/shortvideo/core/t;)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10, v1, v2}, Lcom/qiniu/droid/shortvideo/o/d;->a(Landroid/view/View;II)V

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/u/d;->b(II)Lcom/qiniu/droid/shortvideo/p/g;

    move-result-object v1

    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-boolean v2, v2, Lcom/qiniu/pili/droid/shortvideo/core/e;->b0:Z

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/t;->a(Lcom/qiniu/pili/droid/shortvideo/core/t;)Landroid/view/View;

    move-result-object v2

    new-instance v10, Lcom/qiniu/pili/droid/shortvideo/core/t$b$a;

    invoke-direct {v10, p0, v9}, Lcom/qiniu/pili/droid/shortvideo/core/t$b$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/t$b;Lcom/qiniu/droid/shortvideo/o/d;)V

    invoke-virtual {v2, v10}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/t;->c(Lcom/qiniu/pili/droid/shortvideo/core/t;)V

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/o/d;->f()V

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/o/d;->c()J

    move-result-wide v10

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/o/d;->b()I

    move-result v2

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/a/d;->a()Z

    move-result v12

    if-nez v12, :cond_1

    iget-object v12, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v12, v12, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v12}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->isHWCodecEnabled()Z

    move-result v12

    if-eqz v12, :cond_2

    const/16 v12, 0x4000

    invoke-static {v12}, Landroid/opengl/GLES20;->glClear(I)V

    invoke-virtual {v1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v2, v2, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v2, v10, v11}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(J)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v2, v2, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->f()J

    move-result-wide v12

    sub-long/2addr v10, v12

    invoke-virtual {v8, v10, v11}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    invoke-virtual {v8}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    goto :goto_1

    :cond_2
    if-nez v5, :cond_3

    new-instance v5, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;

    iget-object v12, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v12, v12, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v12}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v12

    iget-object v13, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v13, v13, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v13}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v13

    invoke-direct {v5, v12, v13}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;-><init>(II)V

    :cond_3
    invoke-virtual {v5, v2}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v12, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v12, v12, Lcom/qiniu/pili/droid/shortvideo/core/e;->Z:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v13

    invoke-virtual {v12, v2, v13, v10, v11}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Ljava/nio/ByteBuffer;IJ)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v8}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    invoke-virtual {v7}, Lcom/qiniu/droid/shortvideo/n/d;->b()V

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/o/d;->e()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/e;->a0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->isHWCodecEnabled()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v3}, Landroid/graphics/SurfaceTexture;->release()V

    invoke-virtual {v6}, Landroid/view/Surface;->release()V

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lcom/qiniu/pili/droid/shortvideo/gl/texread/d;->a()V

    :cond_5
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    invoke-static {v0, v4}, Lcom/qiniu/pili/droid/shortvideo/core/t;->a(Lcom/qiniu/pili/droid/shortvideo/core/t;Z)Z

    return-void
.end method
