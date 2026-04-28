.class Lcom/qiniu/droid/shortvideo/s/f$c;
.super Ljava/lang/Object;
.source "VideoMixer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/f;->g()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/f;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/f;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/f$c;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f$c;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/f;->d(Lcom/qiniu/droid/shortvideo/s/f;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f$c;->a:Lcom/qiniu/droid/shortvideo/s/f;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/f;->d(Lcom/qiniu/droid/shortvideo/s/f;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/f$c;->a:Lcom/qiniu/droid/shortvideo/s/f;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/f;->a(Lcom/qiniu/droid/shortvideo/s/f;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    :cond_0
    return-void
.end method
