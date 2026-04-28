.class Lcom/qiniu/droid/shortvideo/s/d$f;
.super Ljava/lang/Object;
.source "VideoFilterManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/d;->c(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

.field final synthetic b:Lcom/qiniu/droid/shortvideo/s/d;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->b:Lcom/qiniu/droid/shortvideo/s/d;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->a:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->a:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->a:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/droid/shortvideo/p/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/b;->o()V

    :cond_0
    new-instance v0, Lcom/qiniu/droid/shortvideo/p/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->a:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-direct {v0, v1}, Lcom/qiniu/droid/shortvideo/p/b;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/d;->h(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/s/d;->i(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/p/b;->a(II)Z

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/b;->p()Z

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/d$f;->a:Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method
