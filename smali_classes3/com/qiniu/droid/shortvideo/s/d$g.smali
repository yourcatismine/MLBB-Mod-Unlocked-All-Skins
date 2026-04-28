.class Lcom/qiniu/droid/shortvideo/s/d$g;
.super Ljava/lang/Object;
.source "VideoFilterManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/Set;

.field final synthetic b:Lcom/qiniu/droid/shortvideo/s/d;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/d;Ljava/util/Set;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->b:Lcom/qiniu/droid/shortvideo/s/d;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->a:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->b:Lcom/qiniu/droid/shortvideo/s/d;

    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Ljava/util/concurrent/ConcurrentHashMap;)Ljava/util/concurrent/ConcurrentHashMap;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->a:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;

    new-instance v2, Lcom/qiniu/droid/shortvideo/p/b;

    invoke-direct {v2, v1}, Lcom/qiniu/droid/shortvideo/p/b;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/d;->h(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/s/d;->i(Lcom/qiniu/droid/shortvideo/s/d;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/p/b;->a(II)Z

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/p/b;->p()Z

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/d$g;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/s/d;->d(Lcom/qiniu/droid/shortvideo/s/d;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method
