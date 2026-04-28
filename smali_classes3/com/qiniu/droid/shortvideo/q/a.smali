.class public final Lcom/qiniu/droid/shortvideo/q/a;
.super Lcom/qiniu/droid/shortvideo/q/b;
.source "AsyncRawFrameExtractor.java"


# instance fields
.field private F:Landroid/os/Handler;

.field private G:Landroid/media/MediaCodec$Callback;


# direct methods
.method public constructor <init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    new-instance p1, Lcom/qiniu/droid/shortvideo/q/a$a;

    invoke-direct {p1, p0}, Lcom/qiniu/droid/shortvideo/q/a$a;-><init>(Lcom/qiniu/droid/shortvideo/q/a;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/a;->G:Landroid/media/MediaCodec$Callback;

    return-void
.end method


# virtual methods
.method protected c()Ljava/lang/String;
    .locals 1

    const-string v0, "AsyncRawFrameExtractor"

    return-object v0
.end method

.method public e()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/a;->F:Landroid/os/Handler;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    :cond_0
    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    move-result v0

    return v0
.end method

.method public run()V
    .locals 2

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->g()V

    invoke-static {}, Landroid/os/Looper;->prepare()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/a;->F:Landroid/os/Handler;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/a;->G:Landroid/media/MediaCodec$Callback;

    invoke-virtual {p0, v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->loop()V

    :cond_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->i()V

    return-void
.end method
