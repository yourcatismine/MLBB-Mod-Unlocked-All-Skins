.class Lcom/qiniu/droid/shortvideo/m/a$b$a;
.super Ljava/lang/Object;
.source "GLContextWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/m/a$b;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/m/a$b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/m/a$b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v0, v0, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->e(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v0, v0, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->e(Lcom/qiniu/droid/shortvideo/m/a;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v1, v1, Lcom/qiniu/droid/shortvideo/m/a$b;->a:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v0, v0, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->g(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/p/a;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v1, v1, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/m/a;->c(Lcom/qiniu/droid/shortvideo/m/a;)I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v2, v2, Lcom/qiniu/droid/shortvideo/m/a$b;->a:[F

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(I[F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v0, v0, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->b(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v2, v1, Lcom/qiniu/droid/shortvideo/m/a$b;->b:[J

    const/4 v3, 0x0

    aget-wide v4, v2, v3

    iget-wide v1, v1, Lcom/qiniu/droid/shortvideo/m/a$b;->c:J

    mul-long v4, v4, v1

    const-wide/32 v1, 0xf4240

    mul-long v4, v4, v1

    invoke-virtual {v0, v4, v5}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v0, v0, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->b(Lcom/qiniu/droid/shortvideo/m/a;)Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$b$a;->a:Lcom/qiniu/droid/shortvideo/m/a$b;

    iget-object v0, v0, Lcom/qiniu/droid/shortvideo/m/a$b;->b:[J

    aget-wide v1, v0, v3

    const-wide/16 v4, 0x1

    add-long/2addr v1, v4

    aput-wide v1, v0, v3

    return-void
.end method
